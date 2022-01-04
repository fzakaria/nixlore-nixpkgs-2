From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: init at 8.0.8
Date: Tue, 04 Jan 2022 11:48:03 +0000
Message-ID: <153388.c1004741941@nixpkgs.nixlore.dev>
In-Reply-To: <153388@nixpkgs.nixlore.dev>
References: <153388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153388#issuecomment-1004741941
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe one remark though: We need to consider later how to proceed with regard to backporting. The seahub removal has not been applied to 21.11 yet #152912, on the other hand the seafile module there never worked anyways due to #148477.
If somehow acceptable, I'd vote for backporting all of this to the stable channel, as seafile at least was supposed to be part of that release, so we might as well fix it.
