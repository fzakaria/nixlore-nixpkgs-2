From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Thu, 07 Jan 2021 15:23:04 +0000
Message-ID: <107747.c756182726@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-756182726
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the pros of sticking with the Darwin Accelerate? The thing is that there are afew related packages that are using OpenBLAS, not sure it matters much though with nixpkgs.
> 
> How can I help?

Good question. As [I said previously](https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-751519992), you can test the octave build without Accelerate, and see if it even builds. If it does, you can test that bug with that code snippet, and if removing Accelerate solves the bug for you, you can open a PR.

If that will not work, we can ask for help from `@danieldk`.
