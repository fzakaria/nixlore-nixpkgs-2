From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Lomiri (Unity8) desktop environment
Date: Thu, 01 Oct 2020 02:19:37 +0000
Message-ID: <99090.c701748963@nixpkgs.nixlore.dev>
In-Reply-To: <99090@nixpkgs.nixlore.dev>
References: <99090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99090#issuecomment-701748963
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Lomiri? Or Unity8?

It was called "Unity8" when Canonical were still developing it (as the next version of Unity, the graphical shell of Ubuntu until LTS 18.04). It has been officially abandoned by Canonical and picked up by the UBports community in 2017. Earlier this year, it has been renamed to "Lomiri". From the repository description:

> Now called Lomiri, but still developed in this repository.

---

> - Runs on Wayland *only* via Mir?
>   - Is Mir some "Wayland implementation"?

For the former, that seems to be the case yes. My understanding of Mir was that it's still an independent display server with some sort of Wayland support, but [MirServer/mir](https://github.com/MirServer/mir) sounds more like it's a Wayland compositor in general now?

> **Mir - Wayland compositor**
> 
> Mir is a set of libraries for building Wayland based shells.

I'm not *super* knowledgable about Wayland, Mir or Lomiri though, sorry.
