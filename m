From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Wed, 28 Jul 2021 17:48:01 +0000
Message-ID: <130380.c888500595@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-888500595
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>don't know if the package is functioning, please help testing if you have a wacom device!

i actually have a  wacom tablet. it is quiet old and i'm not sure if it is still expected to work

it does work out of the box, but the buttons have no function and are not configurable. releasing a click is delayed... that is probably more related to the driver and not the settings

there are not many settings. i changed it from absolute to relative, but it does not change anything. so maybe the settings does not work

![Screenshot from 2021-07-28 19-42-46](https://user-images.githubusercontent.com/91113/127370832-e9c0cf1a-bd91-49b6-add3-243672e62136.png)

the stylus is not detected. maybe that only works with newer models or my hardware is a bit broken. it could be expected
![Screenshot from 2021-07-28 19-45-47](https://user-images.githubusercontent.com/91113/127371302-8af38a04-0adc-4df7-9804-df74dacc397c.png)

i see this in the log

```
Jul 28 19:41:05 gaming .io.elementary.[422492]: WacomToolMap.vala:67: Could not load tablets keyfile '/home/davidak/.cache/io.elementary.switchboard/wacom/devices': No such file or directory
Jul 28 19:41:05 gaming .io.elementary.[422492]: WacomToolMap.vala:74: Could not load tools keyfile '/home/davidak/.cache/io.elementary.switchboard/wacom/tools': No such file or directo
```
