From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Thu, 12 Oct 2023 05:34:27 +0000
Message-ID: <231951.c1758939217@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1758939217
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius you are doing too much with this `uefiPkgs`. I don't think you need any such attribute in Nixpkgs. Simply invoke Nixpkgs with the right `crossPlatform` from NixOS. Do not do any funny bootstrapping in Nixpkgs but let the existing code handle it.
