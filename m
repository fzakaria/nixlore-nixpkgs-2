From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia: unbreak on darwin
Date: Fri, 19 Jun 2020 16:16:10 +0000
Message-ID: <91056.c646725666@nixpkgs.nixlore.dev>
In-Reply-To: <91056@nixpkgs.nixlore.dev>
References: <91056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91056#issuecomment-646725666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar I see you are a trusted user for ofBorg. Could you please trigger a build on darwin?

I appreciate your enthusiasm regarding this package and your motivation to make it build on Darwin, but TBH I don't see much point in this effort, as long as you are not a Darwin user yourself. Let somebody else put on the effort. For completeness, I'd keep this PR open as a draft and perhaps open /or search if an issue's already open for Sequoia's Darwin support so it will be a bit noticable if someone will seek that in the future.

To answer your question, the answer is NO. Building this package is already expensive and I'm not willing to make ofborg test it while it's not tested at all on a human's machine.
