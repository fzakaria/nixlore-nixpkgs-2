From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meerk40t: init at 0.8.0031
Date: Mon, 12 Sep 2022 12:11:18 +0000
Message-ID: <190587.c1243647458@nixpkgs.nixlore.dev>
In-Reply-To: <190587@nixpkgs.nixlore.dev>
References: <190587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190587#issuecomment-1243647458
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meerk40t builds and starts fine, but throws quite a lot of errors when trying to use it

Pushing "Open" in the top left corner crashes the application immediately with `(meerk40t:649701): GLib-GIO-ERROR **: 14:07:10.216: No GSettings schemas are installed on the system`

Pushing Configuration->Config creates the following error:
![2022-09-12T14:09:16,206098615+02:00](https://user-images.githubusercontent.com/2489598/189649667-eb26e2c4-29eb-4c3b-be5b-0f3017526733.png)

And moving the GUI around often results in this error:
![2022-09-12T14:09:32,059589351+02:00](https://user-images.githubusercontent.com/2489598/189649736-45f32e42-00aa-4f80-bc50-e5a9d74319b4.png)


But I haven't used meerk40t on any other system/OS so far, so I can't say if any of these things are related to NixOS
