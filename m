From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "webkitgtk: enable WPE_RENDERER"
Date: Mon, 25 Jan 2021 17:07:53 +0000
Message-ID: <110738.c766965129@nixpkgs.nixlore.dev>
In-Reply-To: <110738@nixpkgs.nixlore.dev>
References: <110738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110738#issuecomment-766965129
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running: `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 110738"`

So far I encountered the following issues:
```
waiting for locks or build slots...
builder for '/nix/store/qkdnn6rsbiwiry5ibah2cdvdkqdpcgwm-linuxx64-20.12.0.12.tar.gz.drv' failed with exit code 1; last 10 log lines:
  (if you do not find version 20.12.0.12 there, try at
  https://www.citrix.com/downloads/workspace-app/
  
  Once you have downloaded the file, please use the following command and re-run the
  installation:
  
  nix-prefetch-url file://$PWD/linuxx64-20.12.0.12.tar.gz
  
  ***
builder for '/nix/store/ipjzirsin7dfr93j53cqyzypwh7y0jqd-linuxx64-20.04.0.21.tar.gz.drv' failed with exit code 1; last 10 log lines:
  (if you do not find version 20.04.0.21 there, try at
  https://www.citrix.com/downloads/workspace-app/
  
  Once you have downloaded the file, please use the following command and re-run the
  installation:
  
  nix-prefetch-url file://$PWD/linuxx64-20.04.0.21.tar.gz
  
  ***
builder for '/nix/store/3l4pkk3lnlzhvksksdk65qr615n92a83-linuxx64-20.06.0.15.tar.gz.drv' failed with exit code 1; last 10 log lines:
  (if you do not find version 20.06.0.15 there, try at
  https://www.citrix.com/downloads/workspace-app/
  
  Once you have downloaded the file, please use the following command and re-run the
  installation:
  
  nix-prefetch-url file://$PWD/linuxx64-20.06.0.15.tar.gz
  
  ***
builder for '/nix/store/a5yv4bx8d8an52ikkpgwn6ah76qairj4-linuxx64-20.10.0.6.tar.gz.drv' failed with exit code 1; last 10 log lines:
  (if you do not find version 20.10.0.6 there, try at
  https://www.citrix.com/downloads/workspace-app/
  
  Once you have downloaded the file, please use the following command and re-run the
  installation:
  
  nix-prefetch-url file://$PWD/linuxx64-20.10.0.6.tar.gz
  
  ***
builder for '/nix/store/fh7yaczn9kknk3hqskb9f74a2ljs7pwj-linuxx64-20.9.0.15.tar.gz.drv' failed with exit code 1; last 10 log lines:
  (if you do not find version 20.9.0.15 there, try at
  https://www.citrix.com/downloads/workspace-app/
  
  Once you have downloaded the file, please use the following command and re-run the
  installation:
  
  nix-prefetch-url file://$PWD/linuxx64-20.9.0.15.tar.gz
  
  ***

```

Still waiting for the command to finnish... but apparently it breaks linuxx64
