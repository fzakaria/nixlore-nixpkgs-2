From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 build of NixOS appears to be broken (boots to console and then black screen; green LED flashes twice intermittently)
Date: Tue, 01 Nov 2022 08:36:06 +0000
Message-ID: <191095.c1298214244@nixpkgs.nixlore.dev>
In-Reply-To: <191095@nixpkgs.nixlore.dev>
References: <191095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191095#issuecomment-1298214244
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as i can tell, yes. There are some settings in the config.txt that may help, but have not done extensive testing yet.
> 
> Some settings from the default config file that look relevant but are commented by default:
> 
> ```
> config_hdmi_boost=4
> ```
> 
> ```
> hdmi_safe=1
> ```
> 
> ```
> hdmi_group=1
> hdmi_mode=1
> ```
> 
> I would be surprised if forcing the resolution down didn't make it work, not sure if that matters for people running CLI-only, thus:
> 
> ```
> framebuffer_width=1280
> framebuffer_height=720
> ```

tried these though still experiencing screen goes dark and monitor goes to sleep. 

I can confirm this did not help with a 4k display or wide screen display.

Just FYI
Original imaged (with suggested changes to config.txt) worked fine with a 7" 1280x720 i have in hand
