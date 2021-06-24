From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use `uuid` attribute on gnome extensions
Date: Thu, 24 Jun 2021 14:42:32 +0000
Message-ID: <126921.c867693050@nixpkgs.nixlore.dev>
In-Reply-To: <126921@nixpkgs.nixlore.dev>
References: <126921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126921#issuecomment-867693050
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a hill to die on but if we use `extensionUuid`, shouldn't we also then do the following:

 - `version` -> `packageVersion`
 - `buildPhase` -> `packageBuildPhase`
 - etc
