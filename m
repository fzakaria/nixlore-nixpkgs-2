From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Fri, 03 Jul 2020 19:13:44 +0000
Message-ID: <91238.c653654490@nixpkgs.nixlore.dev>
In-Reply-To: <91238@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#issuecomment-653654490
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you're not supposed to get that warning and this PR will fix it. The warning is intended to check valid hashes but in the original PR (#83171) I missed the edge cases of "!", "*" and others.
