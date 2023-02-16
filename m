From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Thu, 16 Feb 2023 22:01:56 +0000
Message-ID: <129425.c1433776075@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-1433776075
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there should be an option to allow home-assistant's pip resolver to work -- on the podman install at least, it installs in HASS' data directory, so while stateful, it should work on NixOS.
Something like `services.home-assistant.resolveDependencies`

A real-life Home Assistant configuration is usually a fast-evolving thing, where enabling an integration should be a frictionless experience. NixOS' goal is laudable, and I'll be one of the first to preach it, but in the particular case of Home Assistant I believe it might be a hindrance.
