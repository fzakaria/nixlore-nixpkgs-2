From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Tue, 09 May 2023 16:15:11 +0000
Message-ID: <188002.c1540481215@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1540481215
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `application/javascript` has been moved to `text/javascript`.
You can define new mime types via the parameter `services.nginx.defaultMimeTypes`. Example:
```
  services.nginx.defaultMimeTypes = "/etc/nginx/mime.types";
```
As a sample mime.types can be taken from here - https://github.com/NixOS/nixpkgs/pull/203433 .
