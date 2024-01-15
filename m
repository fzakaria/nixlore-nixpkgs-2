From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx: init at 0.24.2
Date: Mon, 15 Jan 2024 09:26:39 +0000
Message-ID: <197689.c1891665459@nixpkgs.nixlore.dev>
In-Reply-To: <197689@nixpkgs.nixlore.dev>
References: <197689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197689#issuecomment-1891665459
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main motivation for this package was to use the cyclonedx validation feature. However, I since found that validating with https://github.com/python-jsonschema/check-jsonschema against https://github.com/CycloneDX/specification/blob/master/schema/bom-1.5.schema.json provides much more useful error messages.

With that in mind I think perhaps this tool doesn't belong in nixpkgs after all. For those who want it it might be useful to package it as a flake outside of nixpkgs. Closing this one.
