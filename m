From: "vic" <vic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: Fix default component arches
Date: Thu, 29 Sep 2022 17:44:44 +0000
Message-ID: <193554.c1262606273@nixpkgs.nixlore.dev>
In-Reply-To: <193554@nixpkgs.nixlore.dev>
References: <193554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193554#issuecomment-1262606273
X-GitHub-Login: vic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in `aarch64-darwin` by installing  `google-cloud-sdk.withExtraComponents [google-cloud-sdk.components.gke-gcloud-auth-plugin]` and running `gcloud container clusters get-credentials`.
