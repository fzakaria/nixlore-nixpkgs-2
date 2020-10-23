From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl is broken due to DMCA takedown
Date: Fri, 23 Oct 2020 21:36:09 +0000
Message-ID: <101496.c715601005@nixpkgs.nixlore.dev>
In-Reply-To: <101496@nixpkgs.nixlore.dev>
References: <101496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101496#issuecomment-715601005
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be viable to use an unofficial fork?
Otherwise, is it possible to instruct users to do a simple override?
```
youtube-dl.overrideAttrs (_: {
  src = pkgs.fetchgit {
    ...
  };
})
```
