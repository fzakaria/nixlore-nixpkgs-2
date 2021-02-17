From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable automerge in GitHub settings?
Date: Wed, 17 Feb 2021 01:43:23 +0000
Message-ID: <113354.c780236713@nixpkgs.nixlore.dev>
In-Reply-To: <113354@nixpkgs.nixlore.dev>
References: <113354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113354#issuecomment-780236713
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears that there is a big problem in order for Nixpkgs to enable automerge.

In order to be able to use automerge, you _must_ have branch protection rules set for the branch being merged into.

Here's what the branch protection rules setting looks like:

![image](https://user-images.githubusercontent.com/64804/108144250-a400e380-710c-11eb-9b13-8325fd107410.png)

I don't think Nixpkgs has any required CI tasks?  That means that even if we enable automerge here in Nixpkgs, you can't actually use it.  The button doesn't appear on the PR screen.

---------------------------------------

I guess this means that for now we won't be able to use automerge.

However, hopefully at some point GitHub would change the implementation, and automerge would be usable in the situation I described above.  I guess I'll leave this open for now.
