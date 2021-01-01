From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: easily build flatpaks and/or appimages
Date: Fri, 01 Jan 2021 06:28:21 +0000
Message-ID: <108103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108103
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Feature description
We can use dockerTools.buildImage to easily take an existing package and turn it into a docker app. Can we make something similar for Flatpak or AppImage?

The use-case is: I'm making an app, and building it with nix. Now, once I'm done I want to make it available on other linux distros (without having to install nix). Wouldn't it be nice to just wrap it in flatpakTools.buildFlatpak call and have something portable?

## Questions

I'm happy to do some work on this, but I'm not very familiar with the systems involved, so I figured i would also post something here to ask: 
- Am I understanding how these systems work and what they're for correctly? 
- Would this be outside the scope of what nixpkgs does? 
- How much work would this end up being? dockerTools.buildImage seems quite complicated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108103
