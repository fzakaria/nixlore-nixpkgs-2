From: "ckt114" <ckt114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Sun, 23 Apr 2023 16:02:25 +0000
Message-ID: <99280.c1519099789@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1519099789
X-GitHub-Login: ckt114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xlambein Would you able to show me how to install it with `nix-env`? I tried the below command below but it's throwing error.

_command_
`nix-env -f '<nixpkgs>' -iA (google-cloud-sdk.withExtraComponents [google-cloud-sdk.components.cloud-build-local])`

_error_
`
error: attribute '(google-cloud-sdk' in selection path '(google-cloud-sdk.withExtraComponents' not found
       Did you mean google-cloud-sdk?
`
