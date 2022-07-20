From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jitsi: update
Date: Wed, 20 Jul 2022 09:37:10 +0000
Message-ID: <179358.c1190054176@nixpkgs.nixlore.dev>
In-Reply-To: <179358@nixpkgs.nixlore.dev>
References: <179358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179358#issuecomment-1190054176
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 I think this one should be backported to 22.05. The version in there isn't compatible with prosody-12 (only version of prosody in 22.05), leading to [some big compatibility issues](https://github.com/jitsi/jicofo/issues/895)
