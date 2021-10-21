From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.owncast: fix eval
Date: Thu, 21 Oct 2021 15:41:46 +0000
Message-ID: <142041.c948738402@nixpkgs.nixlore.dev>
In-Reply-To: <142041@nixpkgs.nixlore.dev>
References: <142041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142041#issuecomment-948738402
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I'm really sorry it took me 4 days to reply, a medical issue accured (…).
I'm really sorry for the hassle I caused!

Before merging the original PR, we got asked to inlcude a test. We also were given an example for such a test.
I always assumed it worked. I don't know how to manually debugg / test nixosTests.

On my owncast server:
```bash
curl localhost:8989/api/status
{"online":false,"viewerCount":0,"lastConnectTime":null,"lastDisconnectTime":"2021-09-29T12:40:52+02:00","versionNumber":"0.0.9","streamTitle":""}
```
seems to give a response.

In my interpretation, `Connection refused` could mean two things:
- owncast isn't running
- some networking problem (?)
 
I'm really sorry, but I really don't have a clue what could be the cause of the issue.
