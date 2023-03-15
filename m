From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Wed, 15 Mar 2023 12:38:35 +0000
Message-ID: <202692.c1469929933@nixpkgs.nixlore.dev>
In-Reply-To: <202692@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#issuecomment-1469929933
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgweather is now required "to determine the city for EXIF GPS coordinates."

https://gitlab.gnome.org/Incubator/loupe/-/commit/65808f58945b7552537c75dc586e0f9427183d90

---

I haven't tried minifying the [WIP add webp support](https://github.com/NixOS/nixpkgs/pull/202692/commits/89f4b1c3a6030bf721f4a14e45d7f386e0d732c2) changes and at this point I might not bother, just keep what eog has :shrug:

---

latest maeson.build requires gtk4 >=4.9.4
and gtk4-sys with feature v4_10 requires gtk4 >= 4.9

I tried updating to an older release 2023-03-01 which built fine but crashes when trying to run it.
I decided to pull in changes from #218143 and just build the latest which worked fine

---

Going to keep this as draft certainly until #218143 makes it to master and maybe until loupe tags off a release? I'm not sure how the incubation process goes

Link might be useful: https://gitlab.gnome.org/Incubator/Submission/-/issues/1

There are some milestones/project boards:

[Gnome GitLab - Milestones - Core Target](https://gitlab.gnome.org/Incubator/loupe/-/milestones/3#tab-issues)
[Gnome GitLab - Milestones - Core Blocker](https://gitlab.gnome.org/Incubator/loupe/-/milestones/2#tab-issues)

This also might be useful:

![image](https://user-images.githubusercontent.com/9866621/225310543-5bb49fdc-df70-4182-96db-ce7cc10e7329.png)

And some things we might want to test:

[#61 - Flatpak Limitations](https://gitlab.gnome.org/Incubator/loupe/-/issues/61)

---

cc @jtojnar

Would you consider the "Incubation" category as under the gnome maintainer group or would you rather have a separate group or no group and wait until these projects graduate?
