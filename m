From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Mon, 25 Oct 2021 21:02:24 +0000
Message-ID: <141684.c951327711@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-951327711
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kops_1_19` and `1_20` bisect to the coreutils bump; so does `minikube`, but it has a heavier build closure.

Also, the `argo`, `ddosify`, `fly`, and `hcloud` failures (probably others too) look similar. They also seem machine specific as I couldn't reproduce them locally.
