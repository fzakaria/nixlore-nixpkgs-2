From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added krunner-symbols
Date: Fri, 18 Feb 2022 10:27:31 +0000
Message-ID: <130588.c1044288113@nixpkgs.nixlore.dev>
In-Reply-To: <130588@nixpkgs.nixlore.dev>
References: <130588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130588#issuecomment-1044288113
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you just add it to `environment.systemPackages` and it should appear (I dont recall if a restart is necessary)

![Screenshot from 2022-02-18 06-29-25](https://user-images.githubusercontent.com/53281855/154665483-b00d9ca4-ac1f-4099-ac36-25f88c9ee0fe.png)

It shows up as just `symbols`.

In fact I have it added through home-manager using `home.packages` and it also works,
