From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 5.4.0-55.153 -> 5.4.1-55.174
Date: Fri, 22 Oct 2021 06:27:30 +0000
Message-ID: <140506.c949323548@nixpkgs.nixlore.dev>
In-Reply-To: <140506@nixpkgs.nixlore.dev>
References: <140506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140506#issuecomment-949323548
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that would make much of a change, but we need to update evdi in this PR, in a separate commit.

The annoying thing is, that it will be a "unstable" commit. The version of evdi we need, should be stated in the displaylink sources. I can check later if you want.

After that we just need to test, and then we can merge this!
