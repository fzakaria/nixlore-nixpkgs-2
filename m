From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.1.0 -> 4.2.0
Date: Tue, 02 Mar 2021 00:47:38 +0000
Message-ID: <114196.c788456237@nixpkgs.nixlore.dev>
In-Reply-To: <114196@nixpkgs.nixlore.dev>
References: <114196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114196#issuecomment-788456237
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea! Done.

I have noticed that none of the propagatedBuildInputs need to be propagated (their headers are not included by installed libtiff headers, and libtiff does not install static libraries), but unpropagating them may reduce the set of libraries available to dependent projects and possible break their build, so I have not moved them to buildInputs in this PR.
