From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cyclonedx: init at 0.3.7
Date: Fri, 25 Nov 2022 02:19:53 +0000
Message-ID: <199406.c1326954915@nixpkgs.nixlore.dev>
In-Reply-To: <199406@nixpkgs.nixlore.dev>
References: <199406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199406#issuecomment-1326954915
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur You need to add `pkgs.darwin.apple_sdk.frameworks.Security` for Darwin builds (I assume this should work fine on Darwin machines)
