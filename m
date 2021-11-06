From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Sat, 06 Nov 2021 14:29:19 +0000
Message-ID: <117126.c962459854@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#issuecomment-962459854
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Izorkin, sorry for not getting back for such a long time. I'm seeing your pings and I'm aware of this PR (and the other ones you created regarding mastodon). The reason I'm hesitant in approving these is that I'm currently unable to test the changes.

I have no setup with a remote postgresql db and I don't really have time to set one up.

The best way to test these changes would be to have a proper NixOS integration test for Mastodon, that tests both an instance with local redis,postgresql,postfix and one with remote services. But writing that kind of test takes time, which is sparse for me.

I can see that this is an unsatisfiying situation, but I'm afraid I don't really see an easy way out here. In the meantime I'd ask you to refrain from pinging me further on this issue. I'm aware of it and I'll get to it as soon as I have the capacity to test it properly. That being said I'd have nothing against others to test and review this change. It's just that I'm not confident enough to merge this without breaking other people's setups.
