From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add more compressMimeTypes
Date: Tue, 10 Oct 2023 19:35:33 +0000
Message-ID: <245500.c1756103796@nixpkgs.nixlore.dev>
In-Reply-To: <245500@nixpkgs.nixlore.dev>
References: <245500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245500#issuecomment-1756103796
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For compression to work correctly, need to update nginx mime-types (update mailpcap or add media-types package). Or use custom mime-types, example:
```
  services.nginx.defaultMimeTypes - "/etc/nginx/custom-myme.types"
```
