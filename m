From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guayadeque: init at 0.4.7
Date: Tue, 13 Jun 2023 01:45:15 +0000
Message-ID: <237007.c1588389502@nixpkgs.nixlore.dev>
In-Reply-To: <237007@nixpkgs.nixlore.dev>
References: <237007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237007#issuecomment-1588389502
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Aleksanaa for the packaging!
I can’t seem to play audio files though
```
07:14:27 AM IST: Error: can't open file '/home/aroun/.guayadeque/guayadeque.conf' (error 13: Permission denied)
07:14:27 AM IST: Error saving the configuration file '/home/aroun/.guayadeque/guayadeque.conf'
07:14:33 AM IST: Loading '/home/aroun/Music/Demo/1-01 Fantasia super Komm heiliger Geist, BWV 651.mp3'
07:14:33 AM IST: Error: The configured audio output sink is not valid. Autoconfiguring...
07:14:33 AM IST: Error: Unable to create gstreamer element: pb_equalizer <equalizer-10bands>
07:14:33 AM IST: Error: Unable to create gstreamer element: pb_rgvolume <rgvolume>

(guayadeque:22615): GLib-GObject-CRITICAL **: 07:14:33.484: g_object_set: assertion 'G_IS_OBJECT (object)' failed
07:14:33 AM IST: Error: Unable to create gstreamer element: pb_rglimiter <rglimiter>
07:14:33 AM IST: Error: Unable to create gstreamer element: pb_level <level>

(guayadeque:22615): GStreamer-CRITICAL **: 07:14:33.485: gst_element_set_state: assertion 'GST_IS_ELEMENT (element)' failed
07:14:33 AM IST: Error: ee: Failed load of file 'file:///home/aroun/Music/Demo/1-01%20Fantasia%20super%20Komm%20heiliger%20Geist,%20BWV%20651.mp3'
```
