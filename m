From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Thu, 08 Feb 2024 08:04:45 +0000
Message-ID: <230775.c1933544886@nixpkgs.nixlore.dev>
In-Reply-To: <230775@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#issuecomment-1933544886
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this builds now.
However it does not work yet.
It seems the plugin is not finding the model path.
`info: [obs-backgroundremoval]   Model file path: (null)`

PS: On Ubuntu, that model is located at /usr/share/obs/obs-plugins/obs-backgroundremoval/models/mediapipe.onnx

PSS: also getting
`warning: Failed to load 'en-US' text for module: 'obs-backgroundremoval.so'`
later 
``
error: [obs-backgroundremoval] Unable to get model filename models/mediapipe.onnx from plugin.
error: [obs-backgroundremoval] Failed to create ONNXRuntime session. Error code: 1
``
and a lot of `warning: [obs-backgroundremoval] Background mask is empty. This shouldn't happen. Using previous mask.`
