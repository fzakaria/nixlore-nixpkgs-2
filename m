From: "michielboekhoff" <michielboekhoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gke-gcloud-auth-plugin
Date: Wed, 07 Sep 2022 14:37:10 +0000
Message-ID: <182856.c1239478391@nixpkgs.nixlore.dev>
In-Reply-To: <182856@nixpkgs.nixlore.dev>
References: <182856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182856#issuecomment-1239478391
X-GitHub-Login: michielboekhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this doesn't apply to Darwin, but on NixOS I am able to do `google-cloud-sdk.withExtraComponents [google-cloud-sdk.components.gke-gcloud-auth-plugin]` and it shows as having been installed.
