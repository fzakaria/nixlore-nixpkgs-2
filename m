From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: make wireless.interfaces mandatory
Date: Sun, 06 Jun 2021 13:55:01 +0000
Message-ID: <125288.c855403340@nixpkgs.nixlore.dev>
In-Reply-To: <125288@nixpkgs.nixlore.dev>
References: <125288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125288#issuecomment-855403340
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no wireless interfaces on the server. An error occurs while the system is rebuilding:
```
Failed assertions:
- No network interfaces for wpa_supplicant have been configured.
Please, specify at least one using networking.wireless.interfaces.

```
