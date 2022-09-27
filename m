From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bob: 0.5.3 -> 0.6.2
Date: Tue, 27 Sep 2022 15:21:32 +0000
Message-ID: <193180.r1122208625@nixpkgs.nixlore.dev>
In-Reply-To: <193180@nixpkgs.nixlore.dev>
References: <193180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193180#pullrequestreview-1122208625
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how ofborg built it with no issues but `hash` and `vendorHash` should probably be updated
to do that, you can set them to empty strings and copy and paste the new sha256 from the error messages
