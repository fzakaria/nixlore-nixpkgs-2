From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: add config for associations between mimetypes and applications
Date: Thu, 22 Apr 2021 23:28:38 +0000
Message-ID: <120087.c825266027@nixpkgs.nixlore.dev>
In-Reply-To: <120087@nixpkgs.nixlore.dev>
References: <120087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120087#issuecomment-825266027
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an option to enable/disable the settings in the home-manager module, but `xdg.mime.enable` is already used in nixpkgs. To keep the consistency we would have to put everything in a `xdg.mime.[...]` namespace. I would prefer to put them directly `xdg.mime` namespace and not create `mimeapps.list` if all of `addedAssociations`, `defaultApplications`, and `removedAppliactions` are empty.
