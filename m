From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Fri, 11 Feb 2022 13:18:58 +0000
Message-ID: <158968.c1036205773@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1036205773
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was also discussed before https://github.com/NixOS/nixpkgs/pull/158018 was updated to the change that it is now. The performance cost can be estimated as around 0.5%. I think that's not a lot, but it is something we won't get back.
It's based on the eval performance report from the commit statuses, ignoring time (noisy), looking at gc numbers, which are a reasonable proxy for time.
