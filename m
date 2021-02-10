From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nextcloud does not start
Date: Wed, 10 Feb 2021 11:45:57 +0000
Message-ID: <112640.c776652325@nixpkgs.nixlore.dev>
In-Reply-To: <112640@nixpkgs.nixlore.dev>
References: <112640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112640#issuecomment-776652325
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the actual bug here is that the `nextcloud` user has a UID that is in a range where it shouldn't be.
