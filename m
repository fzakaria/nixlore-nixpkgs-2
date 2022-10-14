From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatty: unbreak by migrating to libsoup3
Date: Fri, 14 Oct 2022 06:01:59 +0000
Message-ID: <195872.c1278523732@nixpkgs.nixlore.dev>
In-Reply-To: <195872@nixpkgs.nixlore.dev>
References: <195872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195872#issuecomment-1278523732
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know, maybe we patch what [fedora](https://src.fedoraproject.org/rpms/chatty/c/d141265c646c36a412d614097161918f7dbc5488?branch=rawhide) patches?

Good idea. Fedora's patches didn't cleanly apply, I think because they apply mutations inbetween patches ( https://src.fedoraproject.org/rpms/chatty/blob/d141265c646c36a412d614097161918f7dbc5488/f/chatty.spec#_95 ).

Instead, I took inspiration from Alpine, and have just picked the same commit from master that they did. I have updated the PR accordingly.

I have tested this on my Pinephone and it's able to receive an SMS.
