From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: mark enableGlusterFS as broken
Date: Thu, 03 Jun 2021 18:10:46 +0000
Message-ID: <112358.c854076209@nixpkgs.nixlore.dev>
In-Reply-To: <112358@nixpkgs.nixlore.dev>
References: <112358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112358#issuecomment-854076209
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could a) mention it in the release notes and b) throw an assertion if that broken feature flag is passed. This will not solve the problem but warn users about it. We can't keep the same features in Full packages all the time. At least not across releases. Otherwise we will have to call packages SambaWithAAndBAndCAnd...
