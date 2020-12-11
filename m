From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox won't let me install add-ons. Now what?
Date: Fri, 11 Dec 2020 18:26:09 +0000
Message-ID: <105987.c743352561@nixpkgs.nixlore.dev>
In-Reply-To: <105987@nixpkgs.nixlore.dev>
References: <105987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105987#issuecomment-743352561
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @d4g I think this should be reverted. The disruptions I experienced were annoying, but ultimately that's on me for using `nixos-unstable`; having said that we definitely should not subject other users to this, especially on such a popular package. It took me hours to rebuild my extensions' configs, and a lot of them are never going to be restored. 

Furthermore I think it is probably a good idea to add an in line comment referring to this issue to make the behavior known for future contributors who might attempt the same extension.
