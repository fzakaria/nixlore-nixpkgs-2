From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Mon, 10 Oct 2022 14:10:11 +0000
Message-ID: <157178.c1273376194@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1273376194
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"around" is the problem here. The official release 4.4.1 of Linphone Desktop references a commit in belle-sip that is exactly 1 commit after tag 5.1.12 of belle-sip and 2 commits behind the next tag, which is 5.1.31 (or 5.1.32). So the belle-sip version we currently use in nixpkgs is *not* an official release of belle-sip (and therefore does not have a tag).

Your point is valid and should be taken into account for the next time I (or someone else) updates Linphone. In the meantime, I will try to sort releases with my colleagues at Belledonne Communications to have consistent versioning.
