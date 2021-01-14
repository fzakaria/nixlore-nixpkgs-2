From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reenable working clfswm
Date: Thu, 14 Jan 2021 17:35:56 +0000
Message-ID: <109066.c760349291@nixpkgs.nixlore.dev>
In-Reply-To: <109066@nixpkgs.nixlore.dev>
References: <109066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109066#issuecomment-760349291
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c 
>
>> I am not even the original author of the generating scripts…
>
>Sorry; based on `git log -- /path/to/nix-package.emb`, it looked like you added this in commit 1300795. At any rate, you have the most commits against files in the quicklisp-to-nix directory, so I figured you would be the best person to weigh in on whether or not there were any blocking issues.

Ah, it does reuse my old template from the earlier generator

I am more or less sure that using " or '' based on presence of " in the upstream descriptions is not worth it, and then it is more escaping vs more abuse of '' in the code that is not supposed to be read, so I am not convinced " is even better here.
