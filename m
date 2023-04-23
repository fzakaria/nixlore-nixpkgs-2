From: "ckt114" <ckt114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Sun, 23 Apr 2023 14:16:29 +0000
Message-ID: <99280.c1519078212@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1519078212
X-GitHub-Login: ckt114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI this was just added to nixpkgs. You can do the following:
> 
> ```nix
> google-cloud-sdk.withExtraComponents ([google-cloud-sdk.components.cloud-build-local])
> ```

@xlambein Could you please give the full example how this is used? What file to add this too? Thanks.
