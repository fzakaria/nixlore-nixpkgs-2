From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Fri, 21 Apr 2023 15:59:17 +0000
Message-ID: <225143.c1518035651@nixpkgs.nixlore.dev>
In-Reply-To: <225143@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#issuecomment-1518035651
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made a push with some changes to better accomodate cross in gst-plugins-rs and to not pull in unnecessary deps when specifying only a limited subset of plugins (so that cross can be less painful in not having to build `gtk4` and all that entails if it doesn't have to)

Cross needs #227135 for the csound plugin specifically but it should otherwise be fine now
