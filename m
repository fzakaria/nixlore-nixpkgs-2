From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 26 Dec 2021 01:51:50 +0000
Message-ID: <119132.c1001092999@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1001092999
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson  Thanks for this PR! Are you interested in working further on it?
I'm currently trying to bump to 2.0.2, but are running in some errors.

```
...
 ERROR  Failed to compile with 1 error          11:18:08 PM                                                                                                                                                              
 error  in ../../node_modules/@absinthe/socket-apollo-link/node_modules/@babel/runtime/helpers/newArrowCheck.js                                                                                                          
Syntax Error: Error: EACCES: permission denied, mkdir '/build/mobilizon-js-src/deps/mobilizon/node_modules/.cache'                                                                                                       
ERROR  Error: Build failed with errors.
...
```

Any ideas on what causes this? Replacing the symlink `node_modules` with it's writable contents didn't seem to help here.

Here is my branch, rebased ontop of latest master. https://github.com/erictapen/nixpkgs/tree/mobilizon
