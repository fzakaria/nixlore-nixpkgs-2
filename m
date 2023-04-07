From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotifywm: behave as patch with same binary name as spotify
Date: Fri, 07 Apr 2023 00:35:52 +0000
Message-ID: <222348.r1375709612@nixpkgs.nixlore.dev>
In-Reply-To: <222348@nixpkgs.nixlore.dev>
References: <222348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222348#pullrequestreview-1375709612
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me! Do you think you'd be able to go ahead and add `runHook preInstall` and `runHook postInstall` at the start and end of the `installPhase`, since generally those are supposed to be added when phases are overriden?

(Also I don't quite understand the reason there's a `propagatedBuildInputs` in this derivation? But that's out-of-scope here)
