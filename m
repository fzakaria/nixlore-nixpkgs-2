From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pantheon updates 2023-06-27
Date: Tue, 27 Jun 2023 14:08:36 +0000
Message-ID: <240077.c1609585455@nixpkgs.nixlore.dev>
In-Reply-To: <240077@nixpkgs.nixlore.dev>
References: <240077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240077#issuecomment-1609585455
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Tested filters with `gsettings set io.elementary.desktop.wm.accessibility colorblindness-correction-filter protanopia`
- I am not quite sure about the pantheon portal adding background support, since we enable this in gtk portal as well, and in *lexicographic order* sounds like the gtk one is preferred :thinking: I specifically tested a reboot cycle and `i.e.mail --background` auto starts for me, and making requests on `com.belmoussaoui.ashpd.demo` seems to work, I assume things are fine (I have the impression mail already force use portals)
- switchboard-plug-applications has some re-design!
