From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add musescore
Date: Sat, 20 Feb 2021 01:01:04 +0000
Message-ID: <111643.c782486779@nixpkgs.nixlore.dev>
In-Reply-To: <111643@nixpkgs.nixlore.dev>
References: <111643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111643#issuecomment-782486779
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if there is a policy on this but iiuc a minimal midi file can
be very small so I don't think it would be an issue.

My only concern here is that I wouldn't want the test to break on every new
version so we should ensure that the file is expected to be generated the
same way into the future or do something simpler like "is a midi file" and
optionally other fixed properties like checking the length. However I
wouldn't worry too much about checking the output as the is more in the
domain of the software itself. The NixOS tests are mostly focused on
ensuring that it has been packaged correctly.

>
