From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sun, 01 Nov 2020 13:08:58 +0000
Message-ID: <102225.c720085459@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-720085459
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be easer to use one attribute for users and one for groups?

Might be a better option, although it would make the code more complicated. And also it might end up more confusing if people read the code of the `fetchFromSourceHut` function.
A flag is less complex to understand and adds little overhead IMO.
