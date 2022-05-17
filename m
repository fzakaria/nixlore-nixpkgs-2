From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Tue, 17 May 2022 12:36:50 +0000
Message-ID: <99280.c1128815985@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1128815985
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you will have to do it yourself. You probably want something similar to terraform where you could do `google-cloud-sdk.withPlugins(p: [ p.cloud-build-local])`
