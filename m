From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attribute 'happy_1_19_5' missing
Date: Fri, 18 Dec 2020 04:38:26 +0000
Message-ID: <106660.c747862728@nixpkgs.nixlore.dev>
In-Reply-To: <106660@nixpkgs.nixlore.dev>
References: <106660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106660#issuecomment-747862728
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
...
src/Engine.hs:13:9: error:                                                                                                          
    Module ‘GHCJS.DOM.Types’ does not export ‘castToHTMLElement’                                                                    
   |                                                                                                                                
13 |        (castToHTMLElement, castToElement, Document,
   |         ^^^^^^^^^^^^^^^^^                                                                                                      
                   
src/Engine.hs:13:28: error:     
    Module ‘GHCJS.DOM.Types’ does not export ‘castToElement’                                                                        
   |                                   
13 |        (castToHTMLElement, castToElement, Document,                                                                            
   |                            ^^^^^^^^^^^^^
                                          
builder for '/nix/store/6cdaqmpndifsa0brvg4yf9ib0yzgsy3n-webkit-sodium-0.0.1.drv' failed with exit code 1                           
cannot build derivation '/nix/store/h1adh9z618c3rkv4mr2xpkzl6yhxs16a-ghcjs-8.6.0.1-with-packages.drv': 1 dependencies couldn't be bui
lt                                              
error: build of '/nix/store/h1adh9z618c3rkv4mr2xpkzl6yhxs16a-ghcjs-8.6.0.1-with-packages.drv' failed                                

```                                                      
It seems ghcjs-examples/webkit-sodium in ghcjs86 can't adopt the latest ghcjs-dom-0.9.4.0.
But I don't know the max version that can export right functions.
