From: "snawaz" <snawaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Thu, 16 Jun 2022 14:54:46 +0000
Message-ID: <171863.c1157755045@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1157755045
X-GitHub-Login: snawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malob 

> I wasn't able to quickly fix the following packages:
> [..]
> * `gatsby-cli`: missing dependency `node-gyp-build-optional-packages` which need's to be added to `node-packages.json`.
>  [..]
> I'll fix `gatsby-cli` and `parcel` in a separate PR.

Did you get to chance to fix the issue with `node-gyp-build-optional-packages` being missing? 

I'm also facing `node-gyp-build-optional-packages` being `command not found`. It's a transitive dep in my project. So I don't know if there is any fix to this.. 🤔  I'm kinda new to nodejs and nix.

![image](https://user-images.githubusercontent.com/1185906/174096990-5fecf5f8-5434-4323-a72d-fe65ef8f3729.png)
