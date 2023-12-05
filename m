From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Tue, 05 Dec 2023 18:05:33 +0000
Message-ID: <248972.c1841337783@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1841337783
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @OPNA2608,  
Sure, I'll bump probably sometime this week. Additionally, coolercontrol may need a quick patch release in the interim.  

FYI, this release comes with an optional 'new UI preview' which needs an additional NPM build step before the coolercontrold cargo build. I probably won't include that in this nix build for simplicity right now, as I have quite of bit of development work to do for the project atm. 

Note that there are major build changes coming with 0.18.0 along with a new UI and additional features.
