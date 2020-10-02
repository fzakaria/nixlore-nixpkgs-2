From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Fri, 02 Oct 2020 09:33:27 +0000
Message-ID: <97370.c702627331@nixpkgs.nixlore.dev>
In-Reply-To: <97370@nixpkgs.nixlore.dev>
References: <97370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97370#issuecomment-702627331
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mind trying this one:

(callPackage ../applications/audio/audacity { wxGTK = wxGTK31-gtk3; };)

Assuming this works, we have the following options:

1. keep 2.4.1 with gtk2 as that seems to work, or
2. update to 2.4.2 with gtk3 and accept the visual inconsistencies

In case of 1, we then just wait until upstream releases something that fully works with gtk3.
