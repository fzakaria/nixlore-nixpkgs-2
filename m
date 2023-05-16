From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nixosTest: make modular
Date: Tue, 16 May 2023 14:35:55 +0000
Message-ID: <191540.c1549802971@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540#issuecomment-1549802971
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading through the changes, e77913a680bc9e7bfd2c93047ecfd6697e2402d7 may be the commit to blame, but reverting it is likely to break some other tests' glue.
