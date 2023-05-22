From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: Backport fixes to fix regression in nautilus, mutter
Date: Mon, 22 May 2023 05:07:41 +0000
Message-ID: <233345.c1556541517@nixpkgs.nixlore.dev>
In-Reply-To: <233345@nixpkgs.nixlore.dev>
References: <233345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233345#issuecomment-1556541517
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nautilus issue


Btw [gtk!5744](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5744#note_1709594) reminded me of the famous ["What is the '-->' operator in C/C++?"](https://stackoverflow.com/questions/1642028/what-is-the-operator-in-c-c) question :upside_down_face: 

---

Before this PR:

![](https://github.com/NixOS/nixpkgs/assets/20080233/653e3d01-79ba-4db9-94e9-5fb01e887068)


After this PR:

![](https://github.com/NixOS/nixpkgs/assets/20080233/5f73b7da-eded-4749-96d6-2f6f7a645507)
