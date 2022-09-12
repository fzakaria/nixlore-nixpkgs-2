From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: add version test
Date: Mon, 12 Sep 2022 11:04:05 +0000
Message-ID: <190532.r1103894215@nixpkgs.nixlore.dev>
In-Reply-To: <190532@nixpkgs.nixlore.dev>
References: <190532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190532#pullrequestreview-1103894215
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For maximum correctness the test should match `"Core R${version}"`, or it could erroneously match the strings "API R4.0" , etc that appear in the output.
But, it's probably ok as it is.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
