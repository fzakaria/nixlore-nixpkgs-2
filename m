From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: add config for associations between mimetypes and applications
Date: Thu, 22 Apr 2021 23:41:54 +0000
Message-ID: <120087.c825270066@nixpkgs.nixlore.dev>
In-Reply-To: <120087@nixpkgs.nixlore.dev>
References: <120087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120087#issuecomment-825270066
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the code to accept `listOf str`s and not create `/etc/xdg/mimeapps.list` if the settings are empty (default). Also made some misc. clean ups.
