From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation: nixpkgs manual: move Python reference to the top of Python chapter
Date: Thu, 17 Aug 2023 12:40:51 +0000
Message-ID: <247117.c1682217203@nixpkgs.nixlore.dev>
In-Reply-To: <247117@nixpkgs.nixlore.dev>
References: <247117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247117#issuecomment-1682217203
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, thank you for your comments!

> I am afraid that more ends up in FAQ's which tend to be unorganized instead of structured reference material

All the content that is proposed to be moved under FAQ is already moved in this PR. This is just to avoid getting content deleted before we are ready to house explanations and guides somewhere more fitting. I'm not trying to promote pushing stuff blindly into the FAQ in this chapter.

> I'd rather had the content was written in such a way that it would be part of the reference

This is exactly next step. I'll soon publish an issue summarizing which API (that is, parameters/inputs) is covered where. It'll help clarify how to give a more discoverable shape to the reference and will help seeing what gaps in the reference are already covered by existing docs in this chapter.

> writing reference material for Nixpkgs is extremely hard given we do not have any framework for say extracting docstrings (because you can't have those either).

We are definitely lacking tooling and methodology to achieve good reference coverage for now. This is why I'm focusing on restructuring the content we already have first. Such effort is reusable regardless of the amount of automation we can do for documenting the public interface.
