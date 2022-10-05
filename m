From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil-q: use .sil-q to avoid clashing with sil's data
Date: Wed, 05 Oct 2022 07:40:47 +0000
Message-ID: <194204.r1131002925@nixpkgs.nixlore.dev>
In-Reply-To: <194204@nixpkgs.nixlore.dev>
References: <194204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194204#pullrequestreview-1131002925
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Initial thought: Yes, I think this is sensible! It's also in line with how the actual executable is named.

Update: I'm wondering/worrying about user experience a bit now, as for people who have used it in the past this means that their saved games look "gone" after upgrading (though there are probably only a handful users anyway).

I remember testing if the `sil` and `sil-q` binaries "interfered", but they can actually live together in the same directory peacefully (both version cannot load the other's savefiles due to version mismatches). I'd probably still like to see this merged, as character management in Sil(-Q) is not very transparent UI-wise, and this would imho improve things by removing potential footguns; but I am open to more input/opinions.

Reviewed-by: kenranunderscore <kenranunderscore@users.noreply.github.com>
