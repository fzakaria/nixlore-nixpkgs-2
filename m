From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS v27 segfaults on start
Date: Thu, 10 Jun 2021 17:40:38 +0000
Message-ID: <126410.c858828816@nixpkgs.nixlore.dev>
In-Reply-To: <126410@nixpkgs.nixlore.dev>
References: <126410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126410#issuecomment-858828816
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was indeed our CEF version being out of date. It's practically ancient, from 2019-07-27. Building against latest gives me an OBS that doesn't crash on startup & shows stuff in the Browser source. See #126505 for the fix.
